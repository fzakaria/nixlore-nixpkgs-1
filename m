From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Tue, 10 Jun 2025 13:06:14 +0000
Message-ID: <410468.c2959160211@nixpkgs.nixlore.dev>
In-Reply-To: <410468@nixpkgs.nixlore.dev>
References: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468#issuecomment-2959160211
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my comment above had the same meaning as the Ratchet check mentality, but thanks for the link.

> It's nice to track these, but _boy howdy_ do we spend a lot of review cycles addressing single instances of these issues one at a time.

I think nixpkgs-vet could prevent this. We could recommend people run it locally like formatting code before making PRs, and CI would still hopefully catch these style nits and more major anti-patterns before reviewers.

> [...] instead of increasing the scope of otherwise correct PRs and hold them ransom

Do you mean the "The Ransom Note" section or the "The Death of a Thousand Round Trips" section? And does increasing scope mean fixing nitpicks?

---

Side note, does the OfBorg GitHub Action give a note of warnings during builds, which would be missed otherwise? For example, [`substituteStream --replace`](https://github.com/pbsds/nixpkgs/blob/83176b34bbf6b7d8657788d886307aec6e5921e1/pkgs/stdenv/generic/setup.sh#L1032-L1039).

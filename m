From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Mon, 27 Jan 2025 06:14:39 +0000
Message-ID: <355847.c2614924196@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2614924196
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like a .nix issue.

Another thing, would be nice if we could get a performance report like Ofborg did.

There was already an [implementation in SQL](https://github.com/NixOS/nixpkgs/commit/7ddcf2fafdde4bc5381fd5ee35afb192aca541cd) by @paparodeo (https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525234085), [example](https://github.com/paparodeo/nixpkgs/actions/runs/12237323935). Perhaps anyone wants to reimplement it in Nix?

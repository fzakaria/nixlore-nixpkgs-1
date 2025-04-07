From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider using more fine-grained permissions with `actions/create-github-app-token`
Date: Mon, 07 Apr 2025 18:07:58 +0000
Message-ID: <396875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396875
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/actions/create-github-app-token/pull/168, more fine-grained permissions for the generated tokens were introduced.

We should investigate whether we can make use of that feature for some of the tokens we create in CI.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396875

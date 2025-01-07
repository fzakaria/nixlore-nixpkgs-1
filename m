From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 07 Jan 2025 09:08:51 +0000
Message-ID: <355847.c2574756653@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2574756653
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another issue regarding Tag subjob of Eval failing on #371701:
> 
> [NixOS/nixpkgs/actions/runs/12646467735/job/35237397411?pr=371701](https://github.com/NixOS/nixpkgs/actions/runs/12646467735/job/35237397411?pr=371701)

(It didn't fail, it was skipped.) And the reason is that regular merges by GHA are not evaluated by CI, so there is no base job to compare against.

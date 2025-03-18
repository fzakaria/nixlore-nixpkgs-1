From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ultralytics: 8.3.86 -> 8.3.92
Date: Tue, 18 Mar 2025 10:29:52 +0000
Message-ID: <390905.c2732583198@nixpkgs.nixlore.dev>
In-Reply-To: <390905@nixpkgs.nixlore.dev>
References: <390905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390905#issuecomment-2732583198
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you so much,
> 
> ```
> changelog = "https://github.com/ultralytics/ultralytics/releases/tag/v${version}";
> ```
> 
> I added this line as this but ryantm update bot changed it to `src.tag`. i thought that was the preferred version

[There is no clear consensus on this](https://github.com/NixOS/nixpkgs/issues/367739). Both are fine.
You are right that `ryantm` automatically changes it back to `src.tag`.

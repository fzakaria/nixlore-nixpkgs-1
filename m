From: "tomerleib" <tomerleib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Fails to install on aarch64-darwin
Date: Mon, 17 Feb 2025 09:15:55 +0000
Message-ID: <380944.c2662498072@nixpkgs.nixlore.dev>
In-Reply-To: <380944@nixpkgs.nixlore.dev>
References: <380944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380944#issuecomment-2662498072
X-GitHub-Login: tomerleib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @justkash , unfortunately not.
The main issue isn't with this package, `azure-cli`, but one of the dependent packages: `python312Packages.msal-extensions`.
Apparently some tests aren't working and cause the installation and all related packages, such as `azure-cli` to fail. We will need to wait until a newer version with the fix is released, as version 1.2.0 is broken.

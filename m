From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Thu, 26 Sep 2024 10:40:21 +0000
Message-ID: <344015.c2376585587@nixpkgs.nixlore.dev>
In-Reply-To: <344015@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#issuecomment-2376585587
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2024-09-26 @ 08:02 PM +10:00 UTC, Alexandru Nechita ***@***.***> wrote:
> @wattmto <https://github.com/wattmto> thxx, just rebased
> tho I need to "fix" the updateScript bc as of now `gitUpdater` is
> incapable of recognizing to update the `ghVersion` var and fails
> this can be solved using `Beta` (allowing uppercase in the version)
> instead of trying to force it lowercase
> any guidance?

Just use a capital in the version name. There are a few other packages that do this.

Also, if the zip file being fetched isn't source code to be built, but a pre-compiled package, the sourceProvenance should be adjusted accordingly: https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance

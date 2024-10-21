From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Mon, 21 Oct 2024 13:23:49 +0000
Message-ID: <344300.rc1808818851@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1808806725@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1808806725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1808818851
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -26,4 +26,238 @@ Using the following configuration you can setup a basic installation of Immich:
> [...]
> +Once the above statements have been executed, you may exit the
> +interactive `psql` console by entering `\q` or pressing `Ctrl + D`.
> +
> +Now we can import the modified database dump using the following
> +command:
> +
> +```console
> +# sudo -u postgres psql immich < ./immich-final.sql

Hmm, interesting. I don't think this was needed in my case. But I guess it wouldn't hurt doing this just in case.

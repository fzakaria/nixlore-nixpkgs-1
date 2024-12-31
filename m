From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Tue, 31 Dec 2024 15:44:34 +0000
Message-ID: <368427.rc1900170755@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.62f3255cd8da@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.62f3255cd8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1900170755
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1139,6 +1139,13 @@ lib.mapAttrs mkLicense ({
>      fullName = "Sendmail License";
>    };
>  
> +  sfl = {
> +    fullName = "Source First License 1.1";
> +    url = "https://gitlab.futo.org/videostreaming/grayjay/-/blob/master/LICENSE.md";

Is there no more canonical URL?  If not, maybe would make more sense to just inline this since it seems unlikely to be used for anything else.

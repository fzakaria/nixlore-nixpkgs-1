From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 28 Dec 2024 18:00:06 +0000
Message-ID: <368427.rc1898959516@nixpkgs.nixlore.dev>
In-Reply-To: <368427.rc1898958045@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.rc1898958045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1898959516
X-GitHub-Login: Pandapip1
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
> +    free = false;
> +    redistributable = false;

Feel free to mark resolved comments as resolved!

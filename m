From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Tue, 31 Dec 2024 16:56:30 +0000
Message-ID: <368427.rc1900197873@nixpkgs.nixlore.dev>
In-Reply-To: <368427.rc1900170755@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.rc1900170755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1900197873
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

I suggested that this be added to licenses.nix; given what FUTO seems to have planned, I would be surprised if this remains their only SFL-licensed program suitable for inclusion in nixpkgs.

Right now, at least according to https://sourcefirst.com/#how-can-i-use-a-source-first-license-in-my-software, the URL currently provided is the canonical URL. I suspect this is subject to change, however.

From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsql-injection: init at 0.112
Date: Thu, 04 Sep 2025 10:00:40 +0000
Message-ID: <398510.rc2321501044@nixpkgs.nixlore.dev>
In-Reply-To: <398510.rc2321422843@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev> <398510.rc2321422843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510#discussion_r2321501044
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsql-injection/package.nix b/pkgs/by-name/js/jsql-injection/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +    copyDesktopItems
> +  ];
> +
> +  dontUnpack = true;
> +

I'm currently unable to access the URL you shared it's returning a 502 Bad Gateway error. I'll revisit it once it's resolved.
![Error Screenshot](https://github.com/user-attachments/assets/debdede7-1fd5-45f2-a479-5df08b4744fa)  

In the meantime, I have a question about the update script. Could you clarify in which scenarios this script should be implemented, and what makes it valid in this context? 

My understanding is that such mechanisms are typically used by applications with automatic update functionality where the app can silently fetch and apply updates. However, in the case of `jsql`, it appears the tool only notifies the user of a new version and directs them to a release page (https://github.com/ron190/jsql-injection/releases) , without performing any automatic update. Is that correct? If so, I'd appreciate your insight on how this script fits into that flow.
![Update Notification Screenshot](https://github.com/user-attachments/assets/9bf27833-460d-416b-8ab2-0c6206490804)

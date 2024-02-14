From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Wed, 14 Feb 2024 03:52:15 +0000
Message-ID: <278412.rc1488852970@nixpkgs.nixlore.dev>
In-Reply-To: <278412.rc1477076229@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.rc1477076229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1488852970
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Obtain, parse and analyze EEG, EMG, ECG and other kinds of data from biosensors";
> +    homepage = "https://brainflow.org/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ziguana ];
> +    platforms = platforms.linux;

it's a library

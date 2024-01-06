From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Sat, 06 Jan 2024 02:40:29 +0000
Message-ID: <278412.rc1443568769@nixpkgs.nixlore.dev>
In-Reply-To: <278412.rc1441598880@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.rc1441598880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1443568769
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/brainflow/default.nix b/pkgs/development/libraries/brainflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "BrainFlow is a library intended to obtain, parse and analyze EEG, EMG, ECG and other kinds of data from biosensors.";
> +    homepage = "https://brainflow.org/";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ziguana ];

Moved `platforms` down, I think that's what you meant.

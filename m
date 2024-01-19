From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Fri, 19 Jan 2024 15:42:47 +0000
Message-ID: <281128.rc1459225026@nixpkgs.nixlore.dev>
In-Reply-To: <281128.rc1452770722@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.rc1452770722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1459225026
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -1,39 +1,145 @@
> [...]
> +    "test_application_base_ResNet50V2_channels_last"
> +    "test_application_base_VGG16_channels_last"
> +    "test_application_base_VGG19_channels_last"
> +    "test_application_base_Xception_channels_last"
>    ];
>  
> -  # Couldn't get tests working
> +  # Multiple package conflicts

It's the tensorflow protobuf issue again, right? Did we open anything yet to track it specifically and to reference from other places?

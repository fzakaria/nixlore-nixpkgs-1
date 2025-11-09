From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 09 Nov 2025 10:43:55 +0000
Message-ID: <348202.rc2507866049@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2494755181@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2494755181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2507866049
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/default.nix b/pkgs/development/libraries/azure-sdk-for-cpp/default.nix

Thanks for these suggestions.

I opted to keep the dedicated scope, as these packages are strongly related to each other. I'm not using `makeScopeWithSplicing'`, because all packages in the set are only used with `{propagated,}buildInputs`.

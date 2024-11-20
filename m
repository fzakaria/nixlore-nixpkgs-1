From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk{,_5_2}: use SWIG 4.3.0
Date: Wed, 20 Nov 2024 02:40:03 +0000
Message-ID: <357301.c2487222763@nixpkgs.nixlore.dev>
In-Reply-To: <357301@nixpkgs.nixlore.dev>
References: <357301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357301#issuecomment-2487222763
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indirectly depends on `libselinux`, so I haven’t been able to test the build yet (well, I could merge them together, I’ve just been too lazy since this patch is non‐critical).

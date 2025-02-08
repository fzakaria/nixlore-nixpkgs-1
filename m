From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrypted: init at 0.127.0
Date: Sat, 08 Feb 2025 16:51:46 +0000
Message-ID: <373883.c2645840984@nixpkgs.nixlore.dev>
In-Reply-To: <373883@nixpkgs.nixlore.dev>
References: <373883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883#issuecomment-2645840984
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR needs to go back to the drawing board. The scripted TensorFlow implementation relies on Python 3.9 and specific packages. To resolve the required dependencies, an older Nixpkgs channel needs to be referenced. And then, libedgetpu is not usable due to different GCC library requirements. This problem only arises if one wants to use TensorFlow detection.

I believe this issue cannot be resolved until Scrypted adopts a different, more modern solution for TensorFlow support.

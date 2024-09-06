From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 13:48:56 +0000
Message-ID: <340088.c2334101308@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2334101308
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where are you getting a week from? I see one failed build on https://hydra.nixos.org/job/nixpkgs/trunk/aws-sdk-cpp.x86_64-darwin that looks like it might just be an overloaded builder. @K900 already restarted it.

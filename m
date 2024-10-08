From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] survex: 1.4.3 -> 1.4.11
Date: Tue, 08 Oct 2024 10:55:26 +0000
Message-ID: <347017.c2399521671@nixpkgs.nixlore.dev>
In-Reply-To: <347017@nixpkgs.nixlore.dev>
References: <347017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347017#issuecomment-2399521671
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Not on x86_64-linux, I'm not the primary user of the program, @goatchurchprime is, so he should test it (though he is currently attending Godot Con and may not get a chance until later). I just made it build for him. It doesn't build on aarch64-darwin due to https://termbin.com/pep4 which will be resolved when staging-next is merged into unstable.

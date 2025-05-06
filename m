From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Tue, 06 May 2025 20:27:32 +0000
Message-ID: <403094.c2855886987@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094#issuecomment-2855886987
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds any suggestions on how to go about troubleshooting this? I see the mismatch here in ofborg [x86_64-linux](https://logs.ofborg.org/?attempt_id=f488be60-fce0-4860-9801-3b01deb62d58&key=nixos%2Fnixpkgs.403094) but I cannot reproduce this on my side.

Additionally, it fetches and builds for architectures: [aarch64-linux](https://logs.ofborg.org/?attempt_id=80d72e5d-a2e6-4c3e-b7f5-5d3d2763c0fa&key=nixos%2Fnixpkgs.403094) [aarch64-darwin](https://logs.ofborg.org/?attempt_id=d63216b0-621c-45ac-aa70-4f4c9d3a288f&key=nixos%2Fnixpkgs.403094)
And the fetch looks like its successful for [x86_64-darwin](https://logs.ofborg.org/?attempt_id=0698b6eb-10da-4d1a-8c09-d61bbf03fdcb&key=nixos%2Fnixpkgs.403094) but the tests fail (thats another issue all together)

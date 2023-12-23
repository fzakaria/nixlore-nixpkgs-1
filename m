From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Sat, 23 Dec 2023 21:09:44 +0000
Message-ID: <275638.c1868370656@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1868370656
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wulfsta I think I got it. Added a file next to `bambu-studio` overriding the changed stuff, it is much simpler than the one from `prusa-slicer` as there is only one version and no patches, but I hope I understood correctly. Let me know if this is the approach you had in mind or if I missed something.

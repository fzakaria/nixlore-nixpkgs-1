From: "raphiz" <raphiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Thu, 30 May 2024 06:24:28 +0000
Message-ID: <277721.r2087296400@nixpkgs.nixlore.dev>
In-Reply-To: <277721@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#pullrequestreview-2087296400
X-GitHub-Login: raphiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I had a look at the code and tried it out and it looks great 👍️

I also grepped through all `jar` files in the latest gradle distribution (`gradle-8.7-bin.zip`) and found some other native libraries - not sure if we should/must patch them as well:

- `libjansi.so` in `jansi-1.18.jar` and `kotlin-compiler-embeddable-1.9.22.jar`
- `liblz4-java.so` in `kotlin-compiler-embeddable-1.9.22.jar`

I haven't had any issues so far without it being patched 🤷

Reviewed-by: raphiz <raphiz@users.noreply.github.com>

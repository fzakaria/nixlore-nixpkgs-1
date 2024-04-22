From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 19:20:01 +0000
Message-ID: <305920.c2070732124@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2070732124
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About this PR, @GZGavinZhao I think it's really cool that you're doing this and I'm looking forward to trying it out. 😊

At the same time if this does not work out I think we should be fine with resurrecting this approach: https://github.com/NixOS/nixpkgs/commit/f199cf1c4eaafd411d9bec764645ff7ae433476c or bothering someone about Hydra's size limit.

I'm saying this because I also appreciate the complexity that you are eliminating in `rocblas` with https://github.com/NixOS/nixpkgs/pull/298388, @GZGavinZhao, by getting rid of the code that works around those size limitations.

As long as heroic efforts like this are still fun for the people involved, I think that's great, but at the same time I think we should not have to rely on people's willingness to dig into and backport features like this to get around an infrastructure limitation like this in the first place.

For me, trying to implement this approach myself a second time would probably not have been fun, 😂 but I'm still happy to review. 😊
EDIT: also happy to run `nixpkgs-review` again, feel free to just ping me

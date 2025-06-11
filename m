From: "nodupe" <nodupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (filebot)(refactor)(native libmediainfo fix)
Date: Wed, 11 Jun 2025 14:21:04 +0000
Message-ID: <412423.c2963039746@nixpkgs.nixlore.dev>
In-Reply-To: <412423@nixpkgs.nixlore.dev>
References: <412423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412423#issuecomment-2963039746
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really sorry, I am not at all used to work with git. I was trying to squash all commits in one, sent it to my fork and only after checking it was successful bring it here, but It seems I was not able to. The need to squash was the only issue I could identify about compliance with general guidelines. If you could elaborate more I can try to be more precise. The only changes I did to the original files was the use `  system = stdenv.hostPlatform.system;` and add changes on the bash script. I'm an old man, but new at this. :)

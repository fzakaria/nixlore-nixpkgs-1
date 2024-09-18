From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: add libs to wrapper's LD_LIBRARY_PATH to fix `ollama-cuda`
Date: Wed, 18 Sep 2024 13:51:18 +0000
Message-ID: <342685.c2358532625@nixpkgs.nixlore.dev>
In-Reply-To: <342685@nixpkgs.nixlore.dev>
References: <342685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342685#issuecomment-2358532625
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still works for me. I applied it, purged all old generations, and verified no cuda-merged paths still existed. :+1:

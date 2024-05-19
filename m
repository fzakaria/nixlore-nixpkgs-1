From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.31 -> 0.1.38
Date: Sun, 19 May 2024 20:17:19 +0000
Message-ID: <312608.c2119348344@nixpkgs.nixlore.dev>
In-Reply-To: <312608@nixpkgs.nixlore.dev>
References: <312608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312608#issuecomment-2119348344
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nonetrix How long has it been having these problems, if you remember? I believe the last change to the ollama package was made in  #303708, which has been more than five weeks now. Do you know if that worked at release or not? I just tested 0.1.31 and also found that it doesn't use my gpu, claiming it to be unsupported. I wonder if I never tested 0.1.31 properly, or if some change to rocblas could have caused a transitive change in ollama's behavior.

@drupol do you think it's worth merging now despite the possibility of a problem? since it seems likely that this could fix existing issues with the current version of ollama, which I hadn't considered, and may be more widespread than I realized. I'm no longer entirely confident in my lack of confidence.

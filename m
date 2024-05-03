From: "descention" <descention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama fails to detect amd gpu
Date: Fri, 03 May 2024 03:45:27 +0000
Message-ID: <308206.c2092071336@nixpkgs.nixlore.dev>
In-Reply-To: <308206@nixpkgs.nixlore.dev>
References: <308206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308206#issuecomment-2092071336
X-GitHub-Login: descention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rx580 has a compute version of 8.0 and ollama has a min version of 9.0 [in the code](https://github.com/search?q=repo%3Aollama%2Follama%20RocmComputeMin&type=code). I tried modifying this once before and it crashed ollama. I didn't keep record of the crash.

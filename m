From: "martin-frbg" <martin-frbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Sat, 13 Jul 2024 14:45:43 +0000
Message-ID: <325673.c2226937435@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2226937435
X-GitHub-Login: martin-frbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol thanks, I've got it working now with a clone of your project. had to find out where to enable json in searchxng, but now that it does web queries from Open Webui I find that I cannot reproduce the problem. 
To all affected: what is your cpu please? if anything more recent than Haswell generation (i.e. something with AVX512 capability in addition to AVX/AVX2), can you please try if setting `OPENBLAS_CORETYPE=HASWELL` in your shell environment helps ?

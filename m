From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: broken? apple libffi
Date: Fri, 11 Apr 2025 22:35:06 +0000
Message-ID: <380786.c2798122779@nixpkgs.nixlore.dev>
In-Reply-To: <380786@nixpkgs.nixlore.dev>
References: <380786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380786#issuecomment-2798122779
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I found out previous version of unicorn had broken python wheel.

The root cause is the Github Action not allowing access to SPRR registers. Soo they had broken wheel. 
https://github.com/actions/runner-images/issues/11127

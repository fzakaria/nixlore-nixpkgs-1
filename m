From: "dzaima" <dzaima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bqn: update
Date: Sat, 25 May 2024 14:43:38 +0000
Message-ID: <311543.c2131299205@nixpkgs.nixlore.dev>
In-Reply-To: <311543@nixpkgs.nixlore.dev>
References: <311543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311543#issuecomment-2131299205
X-GitHub-Login: dzaima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres that error would be from not having updated Singeli, I think. Between 0.6.0 and 0.7.0 CBQN updated what Singeli revision it needs, but the custom override here presumably wasn't. In general, every CBQN update needs to come with updated respective Singeli, bytecode (if used), and replxx (if used) to the revisions the submodules specify on the specific CBQN revision, otherwise things will arbitrarily break.

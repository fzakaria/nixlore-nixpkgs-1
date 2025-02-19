From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix NVENC
Date: Wed, 19 Feb 2025 16:11:35 +0000
Message-ID: <383402.c2669108918@nixpkgs.nixlore.dev>
In-Reply-To: <383402@nixpkgs.nixlore.dev>
References: <383402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383402#issuecomment-2669108918
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated pull request. 
Added `lib.optionals cudaSupport`, because thats how most other apps do like sunshine, ollama etc.

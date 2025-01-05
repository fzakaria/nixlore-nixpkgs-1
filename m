From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: update default to OTP 27
Date: Sun, 05 Jan 2025 13:40:54 +0000
Message-ID: <368120.c2571630755@nixpkgs.nixlore.dev>
In-Reply-To: <368120@nixpkgs.nixlore.dev>
References: <368120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368120#issuecomment-2571630755
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no Erlang expert (not even a novice), but my logs were giving me nothing I could understand. If enabled _anything_ in the `listen` array, I got indecipherable Erlang errors. As a last ditch effort I rolled back to 24.10, which worked which led me here to find what had happened since running the initial automated 24.12 update had been working as an overlay.

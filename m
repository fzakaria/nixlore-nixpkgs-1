From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Sat, 06 Sep 2025 10:37:37 +0000
Message-ID: <400941.c3261800414@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-3261800414
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use 8.4.0, this allowed to remove couple more patches. Applied other suggestions from comments here and from Gemini code assist from https://github.com/boltzmannrain/nixpkgs/pull/1

Keeping platforms = linux + darwin, on my machines all are building fine, and removing won't help skip the darwin queue anyway.

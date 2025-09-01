From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Mon, 01 Sep 2025 14:09:16 +0000
Message-ID: <400941.c3242522672@nixpkgs.nixlore.dev>
In-Reply-To: <400941@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#issuecomment-3242522672
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, excluding darwin from platforms didn't help with CI wait time, check on darwin is still pending. Maybe because it was previously requested on this PR?

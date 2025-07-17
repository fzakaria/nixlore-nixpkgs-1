From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: "http://127.0.0.1:43799/completion": EOF
Date: Thu, 17 Jul 2025 00:01:30 +0000
Message-ID: <420687.c3081856796@nixpkgs.nixlore.dev>
In-Reply-To: <420687@nixpkgs.nixlore.dev>
References: <420687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420687#issuecomment-3081856796
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ollama/ollama/issues/7640

is the "relevant" upstream issue. I take it that ollama's CUDA runner wouldn't start on our rigs, so it displays the generic error.

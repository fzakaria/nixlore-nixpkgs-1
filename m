From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Thu, 12 Dec 2024 12:12:20 +0000
Message-ID: <364455.c2538734789@nixpkgs.nixlore.dev>
In-Reply-To: <364455@nixpkgs.nixlore.dev>
References: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455#issuecomment-2538734789
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could definitely be caused by the ollama service's sandboxing configuration, but I don't understand it well enough to say why or how to fix it, especially considering it only appears to affect `/tmp/`. PR #328713 is relevant, you may want to check it out: it's where the current systemd sandbox configuration was set.

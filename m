From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama service missing device for cuda compatibilit on wsl-nixos
Date: Tue, 10 Dec 2024 09:21:50 +0000
Message-ID: <363357.c2530951256@nixpkgs.nixlore.dev>
In-Reply-To: <363357@nixpkgs.nixlore.dev>
References: <363357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363357#issuecomment-2530951256
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt You seem to understand systemd's sandboxing pretty well. As far as you know, is the suggested fix (adding `"/dev/dxg"` to the ollama service's `DeviceAllow` list) a good idea, or could it cause unexpected issues? I don't really understand this.

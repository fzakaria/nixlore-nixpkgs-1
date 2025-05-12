From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimevr: Application launches blank
Date: Mon, 12 May 2025 00:47:38 +0000
Message-ID: <405212.c2870423107@nixpkgs.nixlore.dev>
In-Reply-To: <405212@nixpkgs.nixlore.dev>
References: <405212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405212#issuecomment-2870423107
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect its related to how Webkit-GTK just misbehaves with Nvidia GPUs, you can find out if maybe some of these recommendations fix it https://github.com/tauri-apps/tauri/issues/9394

From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Mon, 26 May 2025 09:47:24 +0000
Message-ID: <409441.c2909104859@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2909104859
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see `full` in the output of `echo $RUST_BACKTRACE`? If not, can you try adding it via `environment.variables.RUST_BACKTRACE = "full";`?

This actually worked!

[wgpu_core.log](https://github.com/user-attachments/files/20439146/wgpu_core.log)

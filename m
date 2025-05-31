From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `watershot`: thread 'main' panicked at src/runtime_data.rs:116:14: called `Option::unwrap()` on a `None` value
Date: Sat, 31 May 2025 21:31:02 +0000
Message-ID: <412752.c2925760548@nixpkgs.nixlore.dev>
In-Reply-To: <412752@nixpkgs.nixlore.dev>
References: <412752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412752#issuecomment-2925760548
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's good that you opened an issue here. Usually we try to package working software. If `watershot` is unmaintained, we'll probably remove it.

Running Plasma Wayland, I get this error: `Failed to parse grim image!: IoError(Error { kind: UnexpectedEof, message: "failed to fill whole buffer" })`

Which desktop do you run?

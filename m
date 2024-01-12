From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to debug executable on macOS
Date: Fri, 12 Jan 2024 19:18:01 +0000
Message-ID: <277958.c1889825181@nixpkgs.nixlore.dev>
In-Reply-To: <277958@nixpkgs.nixlore.dev>
References: <277958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277958#issuecomment-1889825181
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a stopgap solution you can run your lldb like this - `LLDB_DEBUGSERVER_PATH=/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver lldb`

From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant boot with ipu6
Date: Tue, 17 Dec 2024 13:28:13 +0000
Message-ID: <364221.c2548463168@nixpkgs.nixlore.dev>
In-Reply-To: <364221@nixpkgs.nixlore.dev>
References: <364221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364221#issuecomment-2548463168
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's wired that the journals suggest a bug in i915 driver. Are you sure this is exactly the journal when the crash happenes and related to which? If so you should not seek them in journalctl, but /var/lib/systemd/pstore instead.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] New category for sourceProvenance: machineGenerated
Date: Sun, 25 Aug 2024 14:56:18 +0000
Message-ID: <335487.c2308884534@nixpkgs.nixlore.dev>
In-Reply-To: <335487@nixpkgs.nixlore.dev>
References: <335487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335487#issuecomment-2308884534
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think there’s any real difference between binary native code and a machine-generated pile of C except that you can open one of them in a text editor. The difference with binary byte code is, I guess, that it is expected to run on a VM that may or may not have some kind of sandboxing? But I don’t really know why `sourceProvenance` is so elaborate, or what use the distinction would be to people; to me it’s just from source, or not from source.

(But I agree that we need some way to represent this.)

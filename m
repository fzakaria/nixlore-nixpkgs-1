From: "Genei180" <Genei180@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine: what(): No such node (root.devices) on Switch
Date: Fri, 28 Mar 2025 15:18:15 +0000
Message-ID: <394003.c2761670783@nixpkgs.nixlore.dev>
In-Reply-To: <394003@nixpkgs.nixlore.dev>
References: <394003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394003#issuecomment-2761670783
X-GitHub-Login: Genei180
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the Switch it does neither work on boot, nor after Login.

The Service icon Blinks shortly in Plasma in the lower right Corner, and then it seems to fail to start.

In the Shell it Fails too with the call to `sunshine` with the same Error.
With the Exception when its prefixed/run with Sudo.
Than it starts, but im unable to connect with it.

So for me it does not work at all right now with the the same nix Config rebuild.

Intrestingly on rollback it works normally.
But Rebuidling the Same Config the Issue seems to Reapear.

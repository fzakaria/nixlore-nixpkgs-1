From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 20:43:03 +0000
Message-ID: <330379.c2256895128@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2256895128
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However something weird happened: I changed my config so that I get logged in directly in my user on boot (I was using gdm before). With this change, I noticed that my laptop indeed boots properly, as my external monitor is working properly and display my screen as usual.
> 
> The screen of my laptop however is still completely black and buggy, so it does appear to be a GPU issue. Juming to a tty does not solve the issue, the primary screen is still bugged out despite not using a graphical environment.But this means that I have now access to the system while it's broken and can display some logs.
> 
> I ran `journalctl -xe | grep error`, which only gave me the following output, which I believe is unrelated:
> 
> ```
> Jul 29 20:16:52 nixos udiskie[3399]: gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UDisks2 was not provided by any .service files (2)
> ```

could it be https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2256550303 ?

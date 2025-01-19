From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretrack: init at 1.7.0
Date: Sun, 19 Jan 2025 07:51:10 +0000
Message-ID: <374968.c2600745136@nixpkgs.nixlore.dev>
In-Reply-To: <374968@nixpkgs.nixlore.dev>
References: <374968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374968#issuecomment-2600745136
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 374968`
> 
> ### `x86_64-linux`
> ✅ 1 package built:
> * libretrack
> 
> ### Reviewed points
> ✅ 25 | 🔴 0
> ### Possible improvements
> ### Comments
> The package builds and runs.
> 
> The following errors are thrown when started. I am not sure if this is something we can fix here, however.
> 
> ```
> ** (libretrack:615664): CRITICAL **: 08:44:40.689: Failed to read XDG desktop portal settings: GDBus.Error:org.freedesktop.portal.Error.NotFound: Requested setting not found
> ** (libretrack:615664): CRITICAL **: 08:44:40.690: Failed to read XDG desktop portal settings: GDBus.Error:org.freedesktop.portal.Error.NotFound: Requested setting not found
> ** (libretrack:615664): CRITICAL **: 08:44:40.690: Failed to read XDG desktop portal settings: GDBus.Error:org.freedesktop.portal.Error.NotFound: Requested setting not found
> ** (libretrack:615664): CRITICAL **: 08:44:40.691: Failed to read XDG desktop portal settings: GDBus.Error:org.freedesktop.portal.Error.NotFound: Requested setting not found
> ** (libretrack:615664): CRITICAL **: 08:44:40.691: Failed to read XDG desktop portal settings: GDBus.Error:org.freedesktop.portal.Error.NotFound: Requested setting not found
> (libretrack:615664): Atk-CRITICAL **: 08:44:40.691: atk_socket_embed: assertion 'plug_id != NULL' failed
> ```

I haven't gotten any errors when I ran it, don't really know what the issue could be.

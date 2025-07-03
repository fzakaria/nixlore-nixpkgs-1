From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlykey: fails to launch on x86_64 linux
Date: Thu, 03 Jul 2025 00:24:41 +0000
Message-ID: <386751.c3029809493@nixpkgs.nixlore.dev>
In-Reply-To: <386751@nixpkgs.nixlore.dev>
References: <386751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386751#issuecomment-3029809493
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Hyprland, seeing the same, only console output as follows
```
[62409:62434:0702/171118.115755:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[62409:62434:0702/171118.115776:ERROR:select_file_dialog_linux_portal.cc(287)] Failed to read portal version property
[0702/171118.143276:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0702/171118.143404:ERROR:process_memory_range.cc(75)] read out of range
[0702/171118.143416:ERROR:process_memory_range.cc(75)] read out of range
[62409:62435:0702/171123.292822:ERROR:cast_crl.cc(443)] CRL - Verification failed.
```
the `
[0702/171118.143276:ERROR:elf_dynamic_array_reader.h(64)] tag not found
` line goes away when onlykey is run with steam-run, however, the issue still occurs.

From: "Guno327" <Guno327@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Mon, 12 May 2025 17:25:49 +0000
Message-ID: <378980.c2873380178@nixpkgs.nixlore.dev>
In-Reply-To: <378980@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#issuecomment-2873380178
X-GitHub-Login: Guno327
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay in response, got real busy with this semester in uni.

I just tried running the latest version on Gnome and it ran fine.

I also have the `hook_thread_proc [101]` and `APPIMAGE env is not defined, current application is not an AppImage` warnings, but they do not prevent the application from running.

I did not have the `load_input_helper [1827]` warning. It looks like a misconfiguration XServer issue. I would make sure there are no permission issues to your HID and that the DISPLAY env var is set correctly. Other than that I am not sure what the issue would be and as I cannot reproduce on my system I have no way to troubleshoot.

The application runs in the background so it may be running even if you do not see anything happen, check your tray for the tray icon. You can try running with the `--no-overlay` flag which should start a browser session with the overlay instead if you want to ensure functionality.

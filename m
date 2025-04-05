From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 12:17:40 +0000
Message-ID: <396271.c2780691651@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780691651
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm? I noticed that this new snippet completely removes wrapGAppsHook from the function arguments and nativeBuildInputs. My understanding is that this hook is generally quite important for GUI applications (especially Qt/GTK ones like FDM seems to be) to correctly find runtime resources like themes, icons, fonts, and settings, ensuring proper integration with the user's desktop environment.

Could you perhaps shed some light on why wrapGAppsHook was removed in this version? Does FreeDownloadManager have specific characteristics that mean it doesn't need this standard wrapping, or is there an alternative approach being used here that I'm missing? I just want to ensure the package functions correctly and integrates well for users after installation.

From: "parnavh" <parnavh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: broken on sway
Date: Fri, 10 Jan 2025 00:28:50 +0000
Message-ID: <371475.c2581501753@nixpkgs.nixlore.dev>
In-Reply-To: <371475@nixpkgs.nixlore.dev>
References: <371475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371475#issuecomment-2581501753
X-GitHub-Login: parnavh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, using my shell to start kdeconnectd fixes the browser being recognized, Thank you!

The error notification and inability to send files properly remains, I saw a error in the logs though `kf.kio.widgets: Failed to check which JobView API is supported "The name org.kde.kuiserver was not provided by any .service files"` when I send the file from pc to mobile

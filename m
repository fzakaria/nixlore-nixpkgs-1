From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Thu, 03 Oct 2024 21:09:27 +0000
Message-ID: <344875.c2392342603@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2392342603
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh, I'm seeing a regression now. 
![image](https://github.com/user-attachments/assets/2e371c34-6b57-46df-a496-cd22c0574724)
The console is now showing 

Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...

when the app is ran and the window is empty. I wonder what caused that. I swear it was just working...

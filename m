From: "fmiqbal" <fmiqbal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Mon, 28 Oct 2024 02:55:22 +0000
Message-ID: <345125.c2440433714@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2440433714
X-GitHub-Login: fmiqbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AppleSeedTrees that works on mine too, Arch Linux `6.11.5-arch1-1` with `local/microsoft-edge-stable-bin 130.0.2849.56-1`, 

the HubApps file is missing from the new profile, but it will survive microsoft-edge upgrade, I downgrade to 126 (which works fine, then upgrade to 130, and still fine, but when i create new profile in 130, the sidebar didnt works)

![image](https://github.com/user-attachments/assets/029b08f0-c5ae-4a23-8bb9-e48b40b7252a)

I think all the hubapps file is the same ? (i attach HubApps file, just remove the .txt, github doesnt support uploading it)

[HubApps.txt](https://github.com/user-attachments/files/17536771/HubApps.txt)

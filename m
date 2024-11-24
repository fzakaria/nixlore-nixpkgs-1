From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add `--enable-wayland-ime` flag to all Electron packages that uses `NIXOS_OZONE_WL`
Date: Sun, 24 Nov 2024 13:16:59 +0000
Message-ID: <358620.c2495994951@nixpkgs.nixlore.dev>
In-Reply-To: <358620@nixpkgs.nixlore.dev>
References: <358620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358620#issuecomment-2495994951
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with random apps (entering random Japanese character using Mozc): 
|app|image|
|--|--|
|zulip |![image](https://github.com/user-attachments/assets/7cb06e94-2ef3-42a0-8547-fd7a8d2954f5)|
|ytmdesktop| ![image](https://github.com/user-attachments/assets/f6ff90f9-d3fe-427f-bef9-aa9bab922eea)|
|zettlr |![image](https://github.com/user-attachments/assets/4f3de5c9-7bbf-4657-a5b8-e52b2c0c0d56)|
|postman| ![image](https://github.com/user-attachments/assets/69599e42-188e-4921-8897-37a543a9a19a)|
|obsidian| ![image](https://github.com/user-attachments/assets/b6a0b86f-8620-41ca-96a6-2e08a5689f55)|
|drawio| ![image](https://github.com/user-attachments/assets/8be492d0-cce7-42c6-aaab-47b0b22dd6cb)|
|bruno| ![image](https://github.com/user-attachments/assets/a4149c80-87d5-47e7-a0cc-3a43ff91d86e)|
|altair| stuck ![image](https://github.com/user-attachments/assets/df3eb4ba-c9b1-41de-aaee-6259afd6039c)|

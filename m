From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vmware-workstation: 17.5.2 -> 17.6.1
Date: Tue, 15 Oct 2024 08:18:53 +0000
Message-ID: <343028.c2413205988@nixpkgs.nixlore.dev>
In-Reply-To: <343028@nixpkgs.nixlore.dev>
References: <343028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343028#issuecomment-2413205988
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [17.6.1](https://docs.vmware.com/en/VMware-Workstation-Pro/17.6.1/rn/vmware-workstation-1761-pro-release-notes/index.html) has been released a few days ago, so might aswell update to it directly. There's a host-modules fork here [mkubecek/vmware-host-modules#288](https://github.com/mkubecek/vmware-host-modules/pull/288), and I can confirm it works (on 6.11 kernel).

Will do.

> @vifino Do the preinstalled guest tools isos work for you? For me vmware says it can't find them (testing with windows11-x64): ![image](https://private-user-images.githubusercontent.com/35262707/376080737-ec6f0b8a-e0e3-4948-aa19-9226843ee620.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Mjg5ODA1MTcsIm5iZiI6MTcyODk4MDIxNywicGF0aCI6Ii8zNTI2MjcwNy8zNzYwODA3MzctZWM2ZjBiOGEtZTBlMy00OTQ4LWFhMTktOTIyNjg0M2VlNjIwLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDEwMTUlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQxMDE1VDA4MTY1N1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTZmMGE5ZTM1MzQ4YzAzNThlYzE0YmZkNTQzOGRlM2Q5OTBjOTk1YmRiZDU1YzNhNTZkZmFkZWY5YjlhZmZiOWQmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.ovUYZDZry3LyV20b3fl3fBX6MwtTzfRZ-YP1LyzphbI) If vmware can auto download them anyway, maybe we should just drop the `enableGuestTools` option to reduce complexity?

No, the tools ISOs haven't worked for me ever. Does the download work for you? I haven't tested it yet.

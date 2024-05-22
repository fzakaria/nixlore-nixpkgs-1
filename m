From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing Tray: fails to open web ui in new tab or embedded into the app
Date: Wed, 22 May 2024 23:31:44 +0000
Message-ID: <313566.c2125942438@nixpkgs.nixlore.dev>
In-Reply-To: <313566@nixpkgs.nixlore.dev>
References: <313566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313566#issuecomment-2125942438
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Hey so I ran `git checkout 3eaeaeb6b1e0` on the revision you reported in your `nix-info -m`, and I checked these part of the settings of syncthingtray:
> > > ![Screenshot from 2024-05-22 15-58-37](https://private-user-images.githubusercontent.com/10998835/332805473-245186d3-22f2-474d-a97a-62c60d6058f4.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTYzOTE1NDksIm5iZiI6MTcxNjM5MTI0OSwicGF0aCI6Ii8xMDk5ODgzNS8zMzI4MDU0NzMtMjQ1MTg2ZDMtMjJmMi00NzRkLWE5N2EtNjJjNjBkNjA1OGY0LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA1MjIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNTIyVDE1MjA0OVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTRkYTA3NTEzN2VhMDQyZWJjYzhlYzllNDQwODE4MDUxZmE4MTUyZTVkMTAwMGZkZDRmY2JlNGYyNGMxY2I2M2QmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.OrPBFLF3CMuRfoPPBZsMxjcgGmNE5TkoaENB9tFYntM)
> > > And I didn't experience the issue. How are your settings in that section?
> > 
> > 
> > I've tried both but I think I have a problem with my connection settings I keep having `internal errors`
> 
> Sounds like a personal, specific user error. Are you using the syncthing NixOS module? Because it is not trivial to make syncthingtray get access to the API of it, if it is running under a dedicated `syncthing` user.

Just checked and its running under me.
![image](https://github.com/NixOS/nixpkgs/assets/77415970/410a45d6-1c35-47b2-9aa1-4b669d873c65)

From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.8.0 -> 0.9.1
Date: Mon, 13 Jan 2025 23:58:04 +0000
Message-ID: <372508.c2588477498@nixpkgs.nixlore.dev>
In-Reply-To: <372508@nixpkgs.nixlore.dev>
References: <372508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372508#issuecomment-2588477498
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay! I've tested this in 4 DAW's (bespoke synth, reaper, ardour, and bitwig) as well as the standalone version. Here are some notes:
> 
>     * lv2 seems to fail to load everywhere
> 
>     * reaper cannot load any version (no idea why, probably be reaper's fault)
> 
>     * bespoke cannot load the vst3 fx version
> 
>     * making a basic patch in vst3 version in bitwig has a crash when editing text (I'd guess this isn't plugdata's fault).
> 
> 
> plugdata lv2 (instrument) 	plugdata lv2 (fx)
> ![image](https://private-user-images.githubusercontent.com/24578572/402667409-53ed56cc-7d46-468d-a791-dab4969c698a.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzY4MDg5MzIsIm5iZiI6MTczNjgwODYzMiwicGF0aCI6Ii8yNDU3ODU3Mi80MDI2Njc0MDktNTNlZDU2Y2MtN2Q0Ni00NjhkLWE3OTEtZGFiNDk2OWM2OThhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAxMTMlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMTEzVDIyNTAzMlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWM5OTU3ZGZhZDY5YmE0MDk0YzIzMWEzNzE4N2JlYWJjYTEzOThlOGZhNWMwNDdhMmM4MWJkYjVjZDlhZjEwNzAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.Ovx6cVrApdyWkcOTfW4wDH-VIrBueiNw64N3KmXcmww) 	![image](https://private-user-images.githubusercontent.com/24578572/402667450-c8dafa1b-29cb-41e7-9dae-ab43d2fbff2b.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzY4MDg5MzIsIm5iZiI6MTczNjgwODYzMiwicGF0aCI6Ii8yNDU3ODU3Mi80MDI2Njc0NTAtYzhkYWZhMWItMjljYi00MWU3LTlkYWUtYWI0M2QyZmJmZjJiLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAxMTMlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMTEzVDIyNTAzMlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTNkNzc3MjkzNzYzMjMxMjU4NmNlNWEyOTBjNGE4ZjlkYzY0MzlhOGY4Y2I3MGZiN2Y0ZGM2OTM4ODQ4MDlkY2EmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.jar31hQYRXK5-yzHwlcGilW4NFYnsRmqIo9Fm1JJOfM)
> 
> If you can figure out why lv2 isn't working, that would be great. Otherwise, this is looking good!

![image](https://github.com/user-attachments/assets/29c5c7fb-35e9-4b8d-8e2d-8a8deafa01d4)
The LV2 loads in Reaper for me, and I was able to input text in Bitwig with no crashes, may I have your configuration to be able to reproduce the issue? For reference, I am running everything on nixpkgs-unstable.

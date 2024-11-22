From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Fri, 22 Nov 2024 20:49:48 +0000
Message-ID: <356289.c2494772563@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2494772563
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing: my cursor looks weird whenever i hover over the Packet tracer window
> 
> ![image](https://private-user-images.githubusercontent.com/45996170/389082005-e1d21363-d7ae-42bf-a4e2-153d771bf7fa.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzIzMDg0NjgsIm5iZiI6MTczMjMwODE2OCwicGF0aCI6Ii80NTk5NjE3MC8zODkwODIwMDUtZTFkMjEzNjMtZDdhZS00MmJmLWE0ZTItMTUzZDc3MWJmN2ZhLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDExMjIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQxMTIyVDIwNDI0OFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTc1MDFmMTY4N2QxNWI3NTUxZTgxZGRhMjZmY2ZhODVjYzRiYWE3M2EwZmE5YTJhNTA5YmM5MGM5MzFjNmExZDMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.B0TeAlwbCa7O8nAOOphuESUQtvWPOMnpxAHwD6CEpv8)
> 
> Actually the same weird cursor as i see in Steam.. huh
> 
> and under KDE Plasma (aka the Qt GUI), it runs under x11 instead of Wayland, even without any env vars

That looks normal to me as I see that cursor everywhere on my own system. I haven't looked into cursor themes, but could be that packet tracer is trying to use some other cursor icon that is not in your cursor theme. Do you also experience it with PT on master?

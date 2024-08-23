From: "zincentimeter" <zincentimeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinny-desktop: 4.0.3 -> 4.1.0, use hashRouter
Date: Fri, 23 Aug 2024 08:16:42 +0000
Message-ID: <334805.c2306552543@nixpkgs.nixlore.dev>
In-Reply-To: <334805@nixpkgs.nixlore.dev>
References: <334805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334805#issuecomment-2306552543
X-GitHub-Login: zincentimeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting this error when I start cinny-desktop? ![image](https://private-user-images.githubusercontent.com/68757440/358615080-779e1258-8138-4db0-81e9-3e475d5076c8.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjQ0MDEwNDUsIm5iZiI6MTcyNDQwMDc0NSwicGF0aCI6Ii82ODc1NzQ0MC8zNTg2MTUwODAtNzc5ZTEyNTgtODEzOC00ZGIwLTgxZTktM2U0NzVkNTA3NmM4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA4MjMlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwODIzVDA4MTIyNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTVhZmY3MGFmNWFhZTcyYmYwMzI2ZmNkZWE3ZjI2NTY4Y2ZlOWE0ZmQ1ZWY3MmNjMDBhOWE5M2Y2NGUxNzFlNmUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.CCTJknoiHqBe68UofWzy1LYcSOkW1UrAJFQlrmiIiFA)

I have the same problem. Want to add that terminal gives the following msg related to olm. 
The author said that upgrading to 4.1.0 will fix this. Hope this get merged ASAP.
```
** (cinny:316869): WARNING **: 11:11:57.274: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
Asset `home/olm.wasm` not found; fallback to home/olm.wasm.html
Asset `home/olm.wasm` not found; fallback to home/olm.wasm.html
```

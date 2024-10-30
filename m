From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 6.0.0 -> 7.0.1
Date: Wed, 30 Oct 2024 09:24:12 +0000
Message-ID: <350989.c2446301889@nixpkgs.nixlore.dev>
In-Reply-To: <350989@nixpkgs.nixlore.dev>
References: <350989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350989#issuecomment-2446301889
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking the focus away from that, there seems to be some issue with connecting to the web UI and downloading torrents when the server service has been started.
That being unable to connect to `http://localhost:3030/web/` on via a web browser, which also seems to have something to do with torrent downloading somehow. 

The error message in rqbit when trying to run a command
```
Daru@Nix> rqbit server -o ~/Download-dir &
Daru@Nix> rqbit download {magnet url or torrent file}

2024-10-30T09:20:56.885212Z  INFO rqbit: inreased open file limit limit=524288
2024-10-30T09:20:56.906837Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:3030/: error sending request for url (http://127.0.0.1:3030/)
2024-10-30T09:20:56.908726Z ERROR rqbit: error running rqbit: output_folder is required if can't connect to an existing server
```

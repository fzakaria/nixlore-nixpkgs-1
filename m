From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varia: 2025.4.22 -> 2025.5.14
Date: Sun, 25 May 2025 12:51:06 +0000
Message-ID: <409838.c2907808351@nixpkgs.nixlore.dev>
In-Reply-To: <409838@nixpkgs.nixlore.dev>
References: <409838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409838#issuecomment-2907808351
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe because of #403178 (upstream uses 2025.3.31)

I can confirm that the issue no longer occurs with the latest version of yt-dlp (2025.05.22).

    [youtube] Extracting URL: https://www.youtube.com/watch?v=fEv7tsjx7TU
    [youtube] fEv7tsjx7TU: Downloading webpage
    [youtube] fEv7tsjx7TU: Downloading tv client config                                                                                                      
    [youtube] fEv7tsjx7TU: Downloading tv player API JSON
    [youtube] fEv7tsjx7TU: Downloading ios player API JSON
    [youtube] fEv7tsjx7TU: Downloading m3u8 information                                                                                                      
    [info] fEv7tsjx7TU: Downloading 1 format(s): 303+251                                                                                                     
    [download] Destination: /home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f303.webm                                                      
    [download]   0.0% of    2.54MiB at   37.89KiB/s ETA 01:08State saved for download.
    [download] 100% of    2.54MiB in 00:00:01 at 1.83MiB/s
    [download] Destination: /home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f251.webm
    [download]   0.0% of    2.76MiB at   46.78KiB/s ETA 01:00State saved for download.
    [download] 100% of    2.76MiB in 00:00:01 at 2.45MiB/s
    [Merger] Merging formats into "/home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.webm"
    stored temp
    ['/home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f303.webm.part', '/home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f251.webm.part']
    Deleting original file /home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f303.webm (pass -k to keep)
    Deleting original file /home/ulad/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f251.webm (pass -k to keep)

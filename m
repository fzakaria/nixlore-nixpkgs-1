From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varia: 2025.4.22 -> 2025.5.14
Date: Fri, 23 May 2025 01:50:41 +0000
Message-ID: <409838.c2903031452@nixpkgs.nixlore.dev>
In-Reply-To: <409838@nixpkgs.nixlore.dev>
References: <409838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409838#issuecomment-2903031452
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[youtube] Extracting URL: https://www.youtube.com/watch?v=fEv7tsjx7TU
[youtube] fEv7tsjx7TU: Downloading webpage
[youtube] fEv7tsjx7TU: Downloading tv client config                                                                                                       
[youtube] fEv7tsjx7TU: Downloading tv player API JSON                                                                                                     
[youtube] fEv7tsjx7TU: Downloading ios player API JSON                                                                                                    
[youtube] fEv7tsjx7TU: Downloading m3u8 information                                                                                                       
[info] fEv7tsjx7TU: Downloading 1 format(s): 612+233                                                                                                      
[hlsnative] Downloading m3u8 manifest
[hlsnative] Total fragments: 23                                                                                                                           
[download] Destination: /home/aleksana/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f612.mp4
[download] 100.0% of ~   712.00B at    107.73B/s ETA 00:00 (frag 0/23)State saved for download.
[download] 100% of    1.19MiB in 00:00:29 at 41.53KiB/s
stored temp
['/home/aleksana/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f612.mp4.part']
[hlsnative] Downloading m3u8 manifest
[hlsnative] Total fragments: 23                                                                                                                           
[download] Destination: /home/aleksana/Downloads/だきしめるまで。 / MIMI【Covered by Kotoha】.f233.mp4
[download] 100.0% of ~   1.00KiB at    1.03KiB/s ETA Unknown (frag 0/23)ERROR: Unable to download video: [Errno 2] No such file or directory: '/home/aleksana/Downloads/aHR0cHM6Ly93d3cueW91dHViZS5jb20vd2F0Y2gdj1mRXY3dHNqeDdUVQ==.varia'
Traceback (most recent call last):
  File "/nix/store/mj4cczabn3pb04h84wc4z24qg2ww98rh-varia-2025.5.14/share/varia/varia/download/thread.py", line 638, in set_failed
    if (self.download.error_code == "24"):
        ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'YoutubeDL' object has no attribute 'error_code'
```

Unable to download video

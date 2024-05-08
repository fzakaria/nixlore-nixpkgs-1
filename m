From: "pomcom" <pomcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Wed, 08 May 2024 17:22:03 +0000
Message-ID: <310121.c2101055053@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2101055053
X-GitHub-Login: pomcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me as if the download via https://download3.vmware.com/ is no longer supported. 

![image](https://github.com/NixOS/nixpkgs/assets/35217302/51f8d2d8-d3d5-49e5-955f-f4b1a66c4d79)

The download button now links to:
https://customerconnect.vmware.com/site-maintenance)

![image](https://github.com/NixOS/nixpkgs/assets/35217302/78f629a1-0f32-401d-a4fa-c463b7b4ec45)

If I understand the following entry correctly, the binary download will remain and will be available again after the move?
https://knowledge.broadcom.com/external/article?legacyId=97841

https://store-us.vmware.com/workstation_buy_dual
![image](https://github.com/NixOS/nixpkgs/assets/35217302/99ee0229-bb91-419b-a85f-82de839ecdd1)

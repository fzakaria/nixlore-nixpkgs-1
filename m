From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: Add catchuptvandmore and dependencies
Date: Sun, 29 Oct 2023 15:15:39 +0000
Message-ID: <262693.c1784140878@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693#issuecomment-1784140878
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

errors encountered:
- `Error Contents: module 'kodi_six.xbmc' has no attribute 'translatePath'` - looks like the addon needs updating perhaps?
- `2023-10-29 11:05:39.290 T:1259724   error <general>: GetDirectory - Error getting plugin://plugin.video.catchuptvandmore/resources/lib/channels/ch/srgssr/list_sub_categories/?_pickle_=8004956f000000000000007d94288c075f7469746c655f948c06436f6d656479948c076974656d5f6964948c03737266948c0c63617465676f72795f75726e948c3575726e3a7372663a746f7069633a74763a65353230383066632d663336622d343831652d393535662d30373162366338643664633394752e` looks to me like the menu structure doesn't match the website... so again an issue with the addon
- `2023-10-29 11:09:58.479 T:1265861   error <general>: [Catch-up-TV-&-More.support] list indices must be integers or slices, not str` - definitely an issue with the addon
- `2023-10-29 11:11:07.540 T:1266868   error <general>: [Catch-up-TV-&-More.support] 'in <string>' requires string as left operand, not NoneType` - addon
- `2023-10-29 11:11:47.471 T:1267475   error <general>: [Catch-up-TV-&-More.support] 'url'` - addon
- `2023-10-29 11:13:10.962 T:1270956   error <general>: [Catch-up-TV-&-More.support] ('Connection aborted.', RemoteDisconnected('Remote end closed connection without response'))` - looks to be that the video might not be available, or just a connection issue with the provider

---

i was able to start a bunch of videos from a number of countries, though i ran into a ton of issues... all of which seemed to be from the addon itself
i did not run into any widevine issue at all :man_shrugging:

have you ever used this addon before? it doesn't seem well maintained...

From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.13.0 -> 0.13.1
Date: Mon, 29 Jan 2024 20:54:54 +0000
Message-ID: <281831.c1915548507@nixpkgs.nixlore.dev>
In-Reply-To: <281831@nixpkgs.nixlore.dev>
References: <281831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281831#issuecomment-1915548507
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error output from nixpkgs-review pr 281831
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/7jaizs0ga1yb3wm8lpg6mjyk4ip232nm-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Building subPackage ./cmd/gotosocial
Building subPackage ./cmd/gotosocial/action
Building subPackage ./cmd/gotosocial/action/admin/account
Building subPackage ./cmd/gotosocial/action/admin/media
Building subPackage ./cmd/gotosocial/action/admin/media/prune
Building subPackage ./cmd/gotosocial/action/admin/trans
Building subPackage ./cmd/gotosocial/action/debug/config
Building subPackage ./cmd/gotosocial/action/server
Building subPackage ./cmd/gotosocial/action/testrig
Building subPackage ./docs
Building subPackage ./internal/ap
Building subPackage ./internal/api
Building subPackage ./internal/api/activitypub/emoji
Building subPackage ./internal/api/activitypub/publickey
Building subPackage ./internal/api/activitypub/users
Building subPackage ./internal/api/auth
Building subPackage ./internal/api/client/accounts
Building subPackage ./internal/api/client/admin
Building subPackage ./internal/api/client/apps
Building subPackage ./internal/api/client/blocks
Building subPackage ./internal/api/client/bookmarks
Building subPackage ./internal/api/client/customemojis
Building subPackage ./internal/api/client/favourites
Building subPackage ./internal/api/client/featuredtags
Building subPackage ./internal/api/client/filters
Building subPackage ./internal/api/client/followrequests
Building subPackage ./internal/api/client/instance
Building subPackage ./internal/api/client/lists
Building subPackage ./internal/api/client/markers
Building subPackage ./internal/api/client/media
Building subPackage ./internal/api/client/notifications
Building subPackage ./internal/api/client/polls
Building subPackage ./internal/api/client/preferences
Building subPackage ./internal/api/client/reports
Building subPackage ./internal/api/client/search
Building subPackage ./internal/api/client/statuses
Building subPackage ./internal/api/client/streaming
Building subPackage ./internal/api/client/timelines
Building subPackage ./internal/api/client/user
Building subPackage ./internal/api/fileserver
Building subPackage ./internal/api/metrics
Building subPackage ./internal/api/model
Building subPackage ./internal/api/nodeinfo
Building subPackage ./internal/api/util
Building subPackage ./internal/api/wellknown/hostmeta
Building subPackage ./internal/api/wellknown/nodeinfo
Building subPackage ./internal/api/wellknown/webfinger
Building subPackage ./internal/cache
Building subPackage ./internal/cache/domain
Building subPackage ./internal/cleaner
Building subPackage ./internal/config
Building subPackage ./internal/config/gen
Building subPackage ./internal/db
Building subPackage ./internal/db/bundb
Building subPackage ./internal/db/bundb/migrations
Building subPackage ./internal/db/bundb/migrations/20211113114307_init
Building subPackage ./internal/db/bundb/migrations/20220214175650_media_cleanup
Building subPackage ./internal/db/bundb/migrations/20220315160814_admin_account_actions
Building subPackage ./internal/db/bundb/migrations/20220905150505_custom_emoji_updates
Building subPackage ./internal/email
Building subPackage ./internal/federation
Building subPackage ./internal/federation/dereferencing
Building subPackage ./internal/federation/federatingdb
Building subPackage ./internal/gotosocial
Building subPackage ./internal/gtscontext
Building subPackage ./internal/gtserror
Building subPackage ./internal/gtsmodel
Building subPackage ./internal/httpclient
Building subPackage ./internal/id
Building subPackage ./internal/iotools
Building subPackage ./internal/language
Building subPackage ./internal/log
Building subPackage ./internal/media
Building subPackage ./internal/messages
Building subPackage ./internal/metrics
Building subPackage ./internal/middleware
Building subPackage ./internal/oauth
Building subPackage ./internal/oidc
Building subPackage ./internal/paging
Building subPackage ./internal/processing
Building subPackage ./internal/processing/account
Building subPackage ./internal/processing/admin
Building subPackage ./internal/processing/common
Building subPackage ./internal/processing/fedi
Building subPackage ./internal/processing/list
Building subPackage ./internal/processing/markers
Building subPackage ./internal/processing/media
Building subPackage ./internal/processing/polls
Building subPackage ./internal/processing/report
Building subPackage ./internal/processing/search
Building subPackage ./internal/processing/status
Building subPackage ./internal/processing/stream
Building subPackage ./internal/processing/timeline
Building subPackage ./internal/processing/user
Building subPackage ./internal/processing/workers
Building subPackage ./internal/regexes
Building subPackage ./internal/router
Building subPackage ./internal/scheduler
Building subPackage ./internal/state
Building subPackage ./internal/storage
Building subPackage ./internal/stream
Building subPackage ./internal/text
Building subPackage ./internal/timeline
Building subPackage ./internal/tracing
Building subPackage ./internal/trans
Building subPackage ./internal/trans/model
Building subPackage ./internal/transport
Building subPackage ./internal/typeutils
Building subPackage ./internal/uris
Building subPackage ./internal/util
Building subPackage ./internal/validate
Building subPackage ./internal/visibility
Building subPackage ./internal/web
Building subPackage ./internal/workers
Building subPackage ./testrig
buildPhase completed in 1 minutes 54 seconds
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
ok  	github.com/superseriousbusiness/gotosocial/internal/ap	0.093s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/activitypub/emoji	1.614s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/activitypub/users	30.231s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/auth	9.807s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/accounts	97.189s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/admin	57.998s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/bookmarks	6.520s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/favourites	4.165s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/followrequests	17.187s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/instance	27.852s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/lists	4.300s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/media	3.425s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/polls	4.974s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/reports	24.889s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/search	55.944s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/statuses	47.651s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/streaming	1.396s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/client/user	7.534s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/fileserver	2.372s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/util	0.017s
ok  	github.com/superseriousbusiness/gotosocial/internal/api/wellknown/webfinger	7.172s
ok  	github.com/superseriousbusiness/gotosocial/internal/cache/domain	0.003s
ok  	github.com/superseriousbusiness/gotosocial/internal/cleaner	9.705s
ok  	github.com/superseriousbusiness/gotosocial/internal/config	0.292s
ok  	github.com/superseriousbusiness/gotosocial/internal/db/bundb	41.682s
ok  	github.com/superseriousbusiness/gotosocial/internal/email	0.053s
ok  	github.com/superseriousbusiness/gotosocial/internal/federation	40.861s
ok  	github.com/superseriousbusiness/gotosocial/internal/federation/dereferencing	45.770s
ok  	github.com/superseriousbusiness/gotosocial/internal/federation/federatingdb	2.608s
ok  	github.com/superseriousbusiness/gotosocial/internal/gtserror	0.016s
ok  	github.com/superseriousbusiness/gotosocial/internal/httpclient	0.014s
ok  	github.com/superseriousbusiness/gotosocial/internal/language	0.005s
ok  	github.com/superseriousbusiness/gotosocial/internal/log	0.078s
ok  	github.com/superseriousbusiness/gotosocial/internal/media	36.265s
ok  	github.com/superseriousbusiness/gotosocial/internal/middleware	0.074s
ok  	github.com/superseriousbusiness/gotosocial/internal/oauth	0.435s
--- FAIL: TestPage (0.00s)
    --- FAIL: TestPage/minID,_maxID_and_limit_set (0.00s)
        page_test.go:67: minID, maxID and limit set
            page=&{Min:{Name:min_id Value:01HNBFNFGGWT53TJDVF7R6RAHN Order:Ascending} Max:{Name:max_id Value:01HNBFNEH82EBWV8V45STQCSWX Order:Descending} Limit:32} input=[01HNBFM9DRAAW2JSBHB3BAM97X 01HNBFMAD0B9YQH7RD85YT7DWE 01HNBFMBC8V7M23GCQK02T7GPX 01HNBFMCBGBTG9PJKPESG47FMK 01HNBFMDARY2CCSFKMTEQ5007V 01HNBFMEA0KBWCN6MMSA31Q914 01HNBFMF98KED2X07SD22DSS53 01HNBFMG8GBBQ7B4KM82SPQKV4 01HNBFMH7RVX6KFYRW8QDAZVAE 01HNBFMJ70668EPFGSN4K45M6N 01HNBFMK682AEEQE9SHEEEE1W5 01HNBFMM5G8X8PPGZH1F91D501 01HNBFMN4R2B1DCJCZVPZE4S5W 01HNBFMP4088SPER3YZC6CVE39 01HNBFMQ38TSNBBYTCEKF6NAMD 01HNBFMR2GJG5SNWC2QFBWJ0F4 01HNBFMS1R0MHBR9K2SVHKBH1A 01HNBFMT101KH054XAMSRDVC22 01HNBFMV080DBJBW49F4J0EA54 01HNBFMVZGQVGJDHP1YN91STFP 01HNBFMWYRHMBFH6K9MAR150YD 01HNBFMXY0B0JX7KK87CERTQT0 01HNBFMYX8E81FYJYKAP1QM5N8 01HNBFMZWGM95ZVYMHVK9NVBBR 01HNBFN0VRE5ZXTZZFTBY4AMW3 01HNBFN1V00B09SYBJS843WE8G 01HNBFN2T8B6S11HBPGTTFGCKY 01HNBFN3SGV9BG5YWNM6PK5NKE 01HNBFN4RRJTWJV16967NFVZJJ 01HNBFN5R01ZJZEPCTZKAZKF6C 01HNBFN6Q8V6Y9Q76HTJKYRBHP 01HNBFN7PGH8NGG1Z34RQVJQC9 01HNBFN8NRR7R7JZ746M94WNF2 01HNBFN9N0KM88V9M2D7N5D7PS 01HNBFNAM8CH4G35QCKPE4D618 01HNBFNBKGEGSB51XY7EMYYK5K 01HNBFNCJR7CQJAXQHE5SCQ917 01HNBFNDJ0394FWQENSFK564FY 01HNBFNEH82EBWV8V45STQCSWX 01HNBFNFGGWT53TJDVF7R6RAHN 01HNBFNGFRYYNZSR1CP61120DZ 01HNBFNHF0KXJ1WAC87XK25RHS 01HNBFNJE81TX2C1YNWR9AMTZ7 01HNBFNKDGCBD5JCMEW15926SY 01HNBFNMCR5ZHFPPWYN46EPFTJ 01HNBFNNC03CYXKDNQZ7XV1KBC 01HNBFNPB8HB4QQ9A5GQ7SCC0E 01HNBFNQAGHSS9EJG7M7ZY4GK2 01HNBFNR9R0H254F7EA6KP78J7 01HNBFNS9078TTRKVRATBABFW8 01HNBFNT88FG94FQ58SK2WHNE1 01HNBFNV7GQBGQG0X042GZZDRV 01HNBFNW6RE6JZGN7SZQ8PZG2N 01HNBFNX601Z8TV1HVDA161RDK 01HNBFNY58HNZM3X0GMVCGPHPN 01HNBFNZ4GTK4W7DBP2DKWZ0SX 01HNBFP03RNQMN5EZACE90T3YE 01HNBFP130J3RNNWEJ5WE21CB6 01HNBFP2280Y4ZXZG4Q98DCK13 01HNBFP31GJ8X8SGZ0MYYVPFW6 01HNBFP40RP03ANWPT91WP7M7V 01HNBFP500VPMV8GQPWVE6KK79 01HNBFP5Z8NNJ9X6D12EJQE4AC 01HNBFP6YG289Y740Q9SZFQWDC 01HNBFP7XRBGR5X2R0HZHC81EB 01HNBFP8X07WAGXMWSPD0K9KH3 01HNBFP9W8N5QR70KV70ZSZXHZ 01HNBFPAVGWNW9ACS2PN0VYC1D 01HNBFPBTR2YJGM4CTZYS5CSQK 01HNBFPCT07GXAAK5Q2E96RGTG 01HNBFPDS8MQZDW2FCBK63BR5J 01HNBFPERGN90368S7FJVYT80B 01HNBFPFQREDJ417S8JV811JX2 01HNBFPGQ04NY2BVXDN79ZJ38K 01HNBFPHP862AXWPY7B69WMKDK 01HNBFPJNGG1SYJYMRP972H5FF 01HNBFPKMR68C6ARHJY0B0F2R0 01HNBFPMM00ASZ1XNDMTZD0WGY 01HNBFPNK8XJ0ETAX27PQKZRVJ] expect=[01HNBFPNK8XJ0ETAX27PQKZRVJ 01HNBFPMM00ASZ1XNDMTZD0WGY 01HNBFPKMR68C6ARHJY0B0F2R0 01HNBFPJNGG1SYJYMRP972H5FF 01HNBFPHP862AXWPY7B69WMKDK 01HNBFPGQ04NY2BVXDN79ZJ38K 01HNBFPFQREDJ417S8JV811JX2 01HNBFPERGN90368S7FJVYT80B 01HNBFPDS8MQZDW2FCBK63BR5J 01HNBFPCT07GXAAK5Q2E96RGTG 01HNBFPBTR2YJGM4CTZYS5CSQK 01HNBFPAVGWNW9ACS2PN0VYC1D 01HNBFP9W8N5QR70KV70ZSZXHZ 01HNBFP8X07WAGXMWSPD0K9KH3 01HNBFP7XRBGR5X2R0HZHC81EB 01HNBFP6YG289Y740Q9SZFQWDC 01HNBFP5Z8NNJ9X6D12EJQE4AC 01HNBFP500VPMV8GQPWVE6KK79 01HNBFP40RP03ANWPT91WP7M7V 01HNBFP31GJ8X8SGZ0MYYVPFW6 01HNBFP2280Y4ZXZG4Q98DCK13 01HNBFP130J3RNNWEJ5WE21CB6 01HNBFP03RNQMN5EZACE90T3YE 01HNBFNZ4GTK4W7DBP2DKWZ0SX 01HNBFNY58HNZM3X0GMVCGPHPN 01HNBFNX601Z8TV1HVDA161RDK 01HNBFNW6RE6JZGN7SZQ8PZG2N 01HNBFNV7GQBGQG0X042GZZDRV 01HNBFNT88FG94FQ58SK2WHNE1 01HNBFNS9078TTRKVRATBABFW8 01HNBFNR9R0H254F7EA6KP78J7 01HNBFNQAGHSS9EJG7M7ZY4GK2] output=[01HNBFPERGN90368S7FJVYT80B 01HNBFPDS8MQZDW2FCBK63BR5J 01HNBFPCT07GXAAK5Q2E96RGTG 01HNBFPBTR2YJGM4CTZYS5CSQK 01HNBFPAVGWNW9ACS2PN0VYC1D 01HNBFP9W8N5QR70KV70ZSZXHZ 01HNBFP8X07WAGXMWSPD0K9KH3 01HNBFP7XRBGR5X2R0HZHC81EB 01HNBFP6YG289Y740Q9SZFQWDC 01HNBFP5Z8NNJ9X6D12EJQE4AC 01HNBFP500VPMV8GQPWVE6KK79 01HNBFP40RP03ANWPT91WP7M7V 01HNBFP31GJ8X8SGZ0MYYVPFW6 01HNBFP2280Y4ZXZG4Q98DCK13 01HNBFP130J3RNNWEJ5WE21CB6 01HNBFP03RNQMN5EZACE90T3YE 01HNBFNZ4GTK4W7DBP2DKWZ0SX 01HNBFNY58HNZM3X0GMVCGPHPN 01HNBFNX601Z8TV1HVDA161RDK 01HNBFNW6RE6JZGN7SZQ8PZG2N 01HNBFNV7GQBGQG0X042GZZDRV 01HNBFNT88FG94FQ58SK2WHNE1 01HNBFNS9078TTRKVRATBABFW8 01HNBFNR9R0H254F7EA6KP78J7 01HNBFNQAGHSS9EJG7M7ZY4GK2 01HNBFNPB8HB4QQ9A5GQ7SCC0E 01HNBFNNC03CYXKDNQZ7XV1KBC 01HNBFNMCR5ZHFPPWYN46EPFTJ 01HNBFNKDGCBD5JCMEW15926SY 01HNBFNJE81TX2C1YNWR9AMTZ7 01HNBFNHF0KXJ1WAC87XK25RHS 01HNBFNGFRYYNZSR1CP61120DZ]
        page_test.go:71: unexpected paged output
FAIL
FAIL	github.com/superseriousbusiness/gotosocial/internal/paging	0.026s
FAIL
```

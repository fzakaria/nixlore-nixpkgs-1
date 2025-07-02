From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LiveISO Fails to Boot
Date: Wed, 02 Jul 2025 09:44:58 +0000
Message-ID: <420851.c3027190544@nixpkgs.nixlore.dev>
In-Reply-To: <420851@nixpkgs.nixlore.dev>
References: <420851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420851#issuecomment-3027190544
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lshw` from LinuxMint
```
mint
    description: Desktop Computer
    product: h8-1030 (QN561AA#ABA)
    vendor: Hewlett-Packard
    serial: MXX13309DF
    width: 64 bits
    capabilities: smbios-2.6 dmi-2.6 smp vsyscall32
    configuration: boot=normal chassis=desktop family=103C_53316J G=D sku=QN561AA#ABA uuid=b121fb61-8d40-6161-edb4-f16bbbc3c194
  *-core
       description: Motherboard
       product: 2A92
       vendor: FOXCONN
       physical id: 0
       version: 1.01
     *-firmware
          description: BIOS
          vendor: American Megatrends Inc.
          physical id: 0
          version: 6.12
          date: 05/04/2011
          size: 64KiB
          capacity: 1MiB
          capabilities: isa pci pnp upgrade shadowing escd cdboot bootselect socketedrom edd int13floppy1200 int13floppy720 int13floppy2880 int5printscreen int9keyboard int14serial int17printer int10video acpi usb ls120boot zipboot biosbootspecification netboot
     *-cpu
          description: CPU
          product: AMD Phenom(tm) II X6 1090T Processor
          vendor: Advanced Micro Devices [AMD]
          physical id: 4
          bus info: cpu@0
          version: 16.10.0
          slot: CPU 1
          size: 800MHz
          capacity: 3600MHz
          width: 64 bits
          clock: 200MHz
          capabilities: lm fpu fpu_exception wp vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ht syscall nx mmxext fxsr_opt pdpe1gb rdtscp x86-64 3dnowext 3dnow constant_tsc rep_good nopl nonstop_tsc cpuid extd_apicid aperfmperf pni monitor cx16 popcnt lahf_lm cmp_legacy svm extapic cr8_legacy abm sse4a misalignsse 3dnowprefetch osvw ibs skinit wdt cpb hw_pstate vmmcall npt lbrv svm_lock nrip_save pausefilter cpufreq
          configuration: cores=6 enabledcores=6 microcode=16777407
        *-cache:0
             description: L1 cache
             physical id: 5
             slot: L1-Cache
             size: 768KiB
             capacity: 768KiB
             capabilities: pipeline-burst internal varies
             configuration: level=1
        *-cache:1
             description: L2 cache
             physical id: 6
             slot: L2-Cache
             size: 3MiB
             capacity: 3MiB
             capabilities: pipeline-burst internal varies
             configuration: level=2
        *-cache:2
             description: L3 cache
             physical id: 7
             slot: L3-Cache
             size: 6MiB
             capacity: 6MiB
             capabilities: pipeline-burst internal varies
             configuration: level=3
     *-memory
          description: System Memory
          physical id: f
          slot: System board or motherboard
          size: 6GiB
        *-bank:0
             description: [empty]
             product: ModulePartNumber00
             vendor: Manufacturer00
             physical id: 0
             serial: SerNum00
             slot: DIMM1
        *-bank:1
             description: [empty]
             product: ModulePartNumber01
             vendor: Manufacturer01
             physical id: 1
             serial: SerNum01
             slot: DIMM2
        *-bank:2
             description: DIMM DDR3 Synchronous 1333 MHz (0.8 ns)
             product: 16JTF51264AZ-1G4H1
             vendor: Micron
             physical id: 2
             serial: 47ED4729
             slot: DIMM3
             size: 4GiB
             width: 64 bits
             clock: 1333MHz (0.8ns)
        *-bank:3
             description: DIMM DDR3 Synchronous 1333 MHz (0.8 ns)
             product: EBJ20UF8BCF0-DJ-F
             vendor: Elpida
             physical id: 3
             serial: 4130827F
             slot: DIMM4
             size: 2GiB
             width: 64 bits
             clock: 1333MHz (0.8ns)
     *-pci:0
          description: Host bridge
          product: RS880 Host Bridge
          vendor: Advanced Micro Devices, Inc. [AMD]
          physical id: 100
          bus info: pci@0000:00:00.0
          version: 00
          width: 32 bits
          clock: 66MHz
        *-pci:0
             description: PCI bridge
             product: RS780 PCI to PCI bridge (ext gfx port 0)
             vendor: Advanced Micro Devices, Inc. [AMD]
             physical id: 2
             bus info: pci@0000:00:02.0
             version: 00
             width: 32 bits
             clock: 33MHz
             capabilities: pci pm pciexpress msi ht normal_decode bus_master cap_list
             configuration: driver=pcieport
             resources: irq:24 ioport:c000(size=4096) memory:fde00000-fdefffff ioport:d0000000(size=268435456)
           *-display
                description: VGA compatible controller
                product: Turks XT [Radeon HD 6670/7670]
                vendor: Advanced Micro Devices, Inc. [AMD/ATI]
                physical id: 0
                bus info: pci@0000:01:00.0
                logical name: /dev/fb0
                version: 00
                width: 64 bits
                clock: 33MHz
                capabilities: pm pciexpress msi vga_controller bus_master cap_list rom fb
                configuration: depth=32 driver=radeon latency=0 resolution=1600,900
                resources: irq:30 memory:d0000000-dfffffff memory:fdee0000-fdefffff ioport:c000(size=256) memory:c0000-dffff
           *-multimedia
                description: Audio device
                product: Turks HDMI Audio [Radeon HD 6500/6600 / 6700M Series]
                vendor: Advanced Micro Devices, Inc. [AMD/ATI]
                physical id: 0.1
                bus info: pci@0000:01:00.1
                logical name: card1
                logical name: /dev/snd/controlC1
                logical name: /dev/snd/hwC1D0
                logical name: /dev/snd/pcmC1D3p
                version: 00
                width: 64 bits
                clock: 33MHz
                capabilities: pm pciexpress msi bus_master cap_list
                configuration: driver=snd_hda_intel latency=0
                resources: irq:29 memory:fdebc000-fdebffff
              *-input
                   product: HDA ATI HDMI HDMI/DP,pcm=3
                   physical id: 0
                   logical name: input9
                   logical name: /dev/input/event6
        *-pci:1
             description: PCI bridge
             product: RS780/RS880 PCI to PCI bridge (PCIE port 1)
             vendor: Advanced Micro Devices, Inc. [AMD]
             physical id: 5
             bus info: pci@0000:00:05.0
             version: 00
             width: 32 bits
             clock: 33MHz
             capabilities: pci pm pciexpress msi ht normal_decode bus_master cap_list
             configuration: driver=pcieport
             resources: irq:25 memory:fdf00000-fdffffff
           *-network
                description: Wireless interface
                product: RT5390 Wireless 802.11n 1T/1R PCIe
                vendor: Ralink corp.
                physical id: 0
                bus info: pci@0000:02:00.0
                logical name: wlp2s0
                version: 00
                serial: d0:df:9a:a9:f0:7f
                width: 32 bits
                clock: 33MHz
                capabilities: pm msi pciexpress bus_master cap_list ethernet physical wireless
                configuration: broadcast=yes driver=rt2800pci driverversion=6.8.0-51-generic firmware=0.40 latency=0 link=no multicast=yes wireless=IEEE 802.11
                resources: irq:17 memory:fdff0000-fdffffff
        *-pci:2
             description: PCI bridge
             product: RS780/RS880 PCI to PCI bridge (PCIE port 3)
             vendor: Advanced Micro Devices, Inc. [AMD]
             physical id: 7
             bus info: pci@0000:00:07.0
             version: 00
             width: 32 bits
             clock: 33MHz
             capabilities: pci pm pciexpress msi ht normal_decode bus_master cap_list
             configuration: driver=pcieport
             resources: irq:26 memory:fe000000-fe7fffff
           *-multimedia UNCLAIMED
                description: Multimedia controller
                product: SAA7231
                vendor: Philips Semiconductors
                physical id: 0
                bus info: pci@0000:03:00.0
                version: aa
                width: 64 bits
                clock: 33MHz
                capabilities: msi pciexpress pm bus_master cap_list
                configuration: latency=0
                resources: memory:fe400000-fe7fffff memory:fe000000-fe3fffff
        *-pci:3
             description: PCI bridge
             product: RS780/RS880 PCI to PCI bridge (PCIE port 5)
             vendor: Advanced Micro Devices, Inc. [AMD]
             physical id: a
             bus info: pci@0000:00:0a.0
             version: 00
             width: 32 bits
             clock: 33MHz
             capabilities: pci pm pciexpress msi ht normal_decode bus_master cap_list
             configuration: driver=pcieport
             resources: irq:27 ioport:d000(size=4096) memory:fea00000-feafffff ioport:fcf00000(size=1048576)
           *-network
                description: Ethernet interface
                product: RTL8111/8168/8211/8411 PCI Express Gigabit Ethernet Controller
                vendor: Realtek Semiconductor Co., Ltd.
                physical id: 0
                bus info: pci@0000:04:00.0
                logical name: enp4s0
                version: 03
                serial: 3c:d9:2b:5c:d7:47
                size: 1Gbit/s
                capacity: 1Gbit/s
                width: 64 bits
                clock: 33MHz
                capabilities: pm msi pciexpress msix vpd bus_master cap_list rom ethernet physical tp mii 10bt 10bt-fd 100bt 100bt-fd 1000bt 1000bt-fd autonegotiation
                configuration: autonegotiation=on broadcast=yes driver=r8169 driverversion=6.8.0-51-generic duplex=full firmware=rtl_nic/rtl8168d-2.fw ip=192.168.1.226 latency=0 link=yes multicast=yes port=twisted pair speed=1Gbit/s
                resources: irq:18 ioport:d800(size=256) memory:feaff000-feafffff memory:fcffc000-fcffffff memory:feac0000-feadffff
        *-raid
             description: RAID bus controller
             product: SB7x0/SB8x0/SB9x0 SATA Controller [Non-RAID5 mode]
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 11
             bus info: pci@0000:00:11.0
             logical name: scsi0
             logical name: scsi1
             logical name: scsi3
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: raid pm bus_master cap_list emulated
             configuration: driver=ahci latency=64
             resources: irq:22 ioport:b000(size=8) ioport:a000(size=4) ioport:9000(size=8) ioport:8000(size=4) ioport:7000(size=16) memory:fddffc00-fddfffff
           *-disk:0
                description: ATA Disk
                product: INTEL SSDSC2KW25
                physical id: 0
                bus info: scsi@0:0.0.0
                logical name: /dev/sda
                version: 002C
                serial: PHLA808001XY256CGN
                size: 238GiB (256GB)
                capabilities: partitioned partitioned:dos
                configuration: ansiversion=5 logicalsectorsize=512 sectorsize=512 signature=0fb411cf
              *-volume:0
                   description: Windows NTFS volume
                   physical id: 1
                   bus info: scsi@0:0.0.0,1
                   logical name: /dev/sda1
                   version: 3.1
                   serial: a04a-81c8
                   size: 348MiB
                   capacity: 350MiB
                   capabilities: primary bootable ntfs initialized
                   configuration: clustersize=4096 created=2018-08-15 10:25:30 filesystem=ntfs label=System Reserved state=clean
              *-volume:1
                   description: Windows NTFS volume
                   physical id: 2
                   bus info: scsi@0:0.0.0,2
                   logical name: /dev/sda2
                   version: 3.1
                   serial: 58e958e6-1693-f24b-9527-86e06b56c1e1
                   size: 238GiB
                   capacity: 238GiB
                   capabilities: primary ntfs initialized
                   configuration: clustersize=4096 created=2018-08-15 10:26:31 filesystem=ntfs state=clean
           *-disk:1
                description: ATA Disk
                product: HP SSD S700 250G
                physical id: 1
                bus info: scsi@1:0.0.0
                logical name: /dev/sdb
                version: 0A0
                serial: HBSA21350202617
                size: 232GiB (250GB)
                capabilities: partitioned partitioned:luks
                configuration: ansiversion=5 logicalsectorsize=512 sectorsize=512
              *-volume
                   description: Linux Unified Key Setup volume
                   physical id: 0
                   logical name: /dev/sdb
                   serial: 67f91b54-ed66-4123-a851-98e015916e81
                   size: 232GiB
                   capacity: 232GiB
                   width: 2275130584 bits
                   capabilities: encrypted luks initialized
                   configuration: bits=15160032472 filesystem=luks hash=sha256 version=2
           *-cdrom
                description: DVD-RAM writer
                product: BDDVDRW CH20L
                vendor: hp
                physical id: 0.0.0
                bus info: scsi@3:0.0.0
                logical name: /dev/cdrom
                logical name: /dev/sr0
                version: BC34
                capabilities: removable audio cd-r cd-rw dvd dvd-r dvd-ram
                configuration: ansiversion=5 status=nodisc
        *-usb:0
             description: USB controller
             product: SB7x0/SB8x0/SB9x0 USB OHCI0 Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 12
             bus info: pci@0000:00:12.0
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: ohci bus_master
             configuration: driver=ohci-pci latency=64
             resources: irq:16 memory:fddfe000-fddfefff
           *-usbhost
                product: OHCI PCI host controller
                vendor: Linux 6.8.0-51-generic ohci_hcd
                physical id: 1
                bus info: usb@1
                logical name: usb1
                version: 6.08
                capabilities: usb-1.10
                configuration: driver=hub slots=3 speed=12Mbit/s
              *-usb
                   description: Mouse
                   product: Logitech USB Optical Mouse
                   vendor: Logitech
                   physical id: 3
                   bus info: usb@1:3
                   logical name: input5
                   logical name: /dev/input/event2
                   logical name: /dev/input/mouse0
                   version: 72.00
                   capabilities: usb-2.00 usb
                   configuration: driver=usbhid maxpower=100mA speed=2Mbit/s
        *-usb:1
             description: USB controller
             product: SB7x0 USB OHCI1 Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 12.1
             bus info: pci@0000:00:12.1
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: ohci bus_master
             configuration: driver=ohci-pci latency=64
             resources: irq:16 memory:fddfd000-fddfdfff
           *-usbhost
                product: OHCI PCI host controller
                vendor: Linux 6.8.0-51-generic ohci_hcd
                physical id: 1
                bus info: usb@4
                logical name: usb4
                version: 6.08
                capabilities: usb-1.10
                configuration: driver=hub slots=3 speed=12Mbit/s
        *-usb:2
             description: USB controller
             product: SB7x0/SB8x0/SB9x0 USB EHCI Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 12.2
             bus info: pci@0000:00:12.2
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: pm debug ehci bus_master cap_list
             configuration: driver=ehci-pci latency=64
             resources: irq:17 memory:fddff800-fddff8ff
           *-usbhost
                product: EHCI Host Controller
                vendor: Linux 6.8.0-51-generic ehci_hcd
                physical id: 1
                bus info: usb@2
                logical name: usb2
                version: 6.08
                capabilities: usb-2.00
                configuration: driver=hub slots=6 speed=480Mbit/s
              *-usb:0
                   description: Video
                   product: USB 2.0 Camera
                   vendor: SunplusIT Inc
                   physical id: 4
                   bus info: usb@2:4
                   logical name: card2
                   logical name: /dev/snd/controlC2
                   logical name: /dev/snd/pcmC2D0c
                   version: 4.01
                   serial: 20201211V0
                   capabilities: usb-2.00
                   configuration: driver=snd-usb-audio maxpower=500mA speed=480Mbit/s
              *-usb:1
                   description: Mass storage device
                   product: Cruzer Glide
                   vendor: SanDisk
                   physical id: 6
                   bus info: usb@2:6
                   logical name: scsi6
                   version: 2.01
                   serial: 20052845020CBF51C16A
                   capabilities: usb-2.00 scsi emulated scsi-host
                   configuration: driver=usb-storage maxpower=200mA speed=480Mbit/s
                 *-disk
                      description: SCSI Disk
                      product: Cruzer Glide
                      vendor: SanDisk
                      physical id: 0.0.0
                      bus info: scsi@6:0.0.0
                      logical name: /dev/sdc
                      version: 2.01
                      serial: 20052845020CBF51C16A
                      size: 29GiB (32GB)
                      capabilities: partitioned partitioned:dos
                      configuration: ansiversion=6 logicalsectorsize=512 sectorsize=512 signature=2c1005e5
                    *-volume:0
                         description: HPFS/NTFS partition
                         physical id: 1
                         bus info: scsi@6:0.0.0,1
                         logical name: /dev/sdc1
                         capacity: 29GiB
                         capabilities: primary bootable
                    *-volume:1 UNCLAIMED
                         description: Windows FAT volume
                         vendor: mkfs.fat
                         physical id: 2
                         bus info: scsi@6:0.0.0,2
                         version: FAT16
                         serial: 626b-4255
                         size: 31MiB
                         capacity: 32MiB
                         capabilities: primary boot fat initialized
                         configuration: FATs=2 filesystem=fat label=VTOYEFI
        *-usb:3
             description: USB controller
             product: SB7x0/SB8x0/SB9x0 USB OHCI0 Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 13
             bus info: pci@0000:00:13.0
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: ohci bus_master
             configuration: driver=ohci-pci latency=64
             resources: irq:18 memory:fddfc000-fddfcfff
           *-usbhost
                product: OHCI PCI host controller
                vendor: Linux 6.8.0-51-generic ohci_hcd
                physical id: 1
                bus info: usb@5
                logical name: usb5
                version: 6.08
                capabilities: usb-1.10
                configuration: driver=hub slots=3 speed=12Mbit/s
              *-usb:0
                   description: Printer
                   product: FAX4100e IntelliFax 4100e
                   vendor: Brother Industries, Ltd
                   physical id: 1
                   bus info: usb@5:1
                   version: 1.00
                   serial: BROK9J981913
                   capabilities: usb-1.00 bidirectional
                   configuration: driver=usblp maxpower=2mA speed=12Mbit/s
              *-usb:1
                   description: Keyboard
                   product: Generic USB K/B System Control
                   vendor: PCPlay
                   physical id: 2
                   bus info: usb@5:2
                   logical name: input6
                   logical name: /dev/input/event3
                   logical name: input6::capslock
                   logical name: input6::compose
                   logical name: input6::kana
                   logical name: input6::numlock
                   logical name: input6::scrolllock
                   logical name: input7
                   logical name: /dev/input/event4
                   logical name: /dev/input/mouse1
                   logical name: input8
                   logical name: /dev/input/event5
                   version: 0.01
                   capabilities: usb-1.10 usb
                   configuration: driver=usbhid maxpower=100mA speed=2Mbit/s
        *-usb:4
             description: USB controller
             product: SB7x0 USB OHCI1 Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 13.1
             bus info: pci@0000:00:13.1
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: ohci bus_master
             configuration: driver=ohci-pci latency=64
             resources: irq:18 memory:fddf7000-fddf7fff
           *-usbhost
                product: OHCI PCI host controller
                vendor: Linux 6.8.0-51-generic ohci_hcd
                physical id: 1
                bus info: usb@6
                logical name: usb6
                version: 6.08
                capabilities: usb-1.10
                configuration: driver=hub slots=3 speed=12Mbit/s
        *-usb:5
             description: USB controller
             product: SB7x0/SB8x0/SB9x0 USB EHCI Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 13.2
             bus info: pci@0000:00:13.2
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: pm debug ehci bus_master cap_list
             configuration: driver=ehci-pci latency=64
             resources: irq:19 memory:fddff400-fddff4ff
           *-usbhost
                product: EHCI Host Controller
                vendor: Linux 6.8.0-51-generic ehci_hcd
                physical id: 1
                bus info: usb@3
                logical name: usb3
                version: 6.08
                capabilities: usb-2.00
                configuration: driver=hub slots=6 speed=480Mbit/s
              *-usb
                   description: Mass storage device
                   product: Mass Storage Device
                   vendor: Generic
                   physical id: 6
                   bus info: usb@3:6
                   logical name: scsi7
                   version: 1.00
                   serial: 058F63626476
                   capabilities: usb-2.00 scsi emulated scsi-host
                   configuration: driver=usb-storage maxpower=250mA speed=480Mbit/s
                 *-disk:0
                      description: SCSI Disk
                      product: SD/MMC
                      vendor: Generic-
                      physical id: 0.0.0
                      bus info: scsi@7:0.0.0
                      logical name: /dev/sdd
                      version: 1.00
                      capabilities: removable
                      configuration: logicalsectorsize=512 sectorsize=512
                    *-medium
                         physical id: 0
                         logical name: /dev/sdd
                 *-disk:1
                      description: SCSI Disk
                      product: Compact Flash
                      vendor: Generic-
                      physical id: 0.0.1
                      bus info: scsi@7:0.0.1
                      logical name: /dev/sde
                      version: 1.01
                      capabilities: removable
                      configuration: logicalsectorsize=512 sectorsize=512
                    *-medium
                         physical id: 0
                         logical name: /dev/sde
                 *-disk:2
                      description: SCSI Disk
                      product: SM/xD-Picture
                      vendor: Generic-
                      physical id: 0.0.2
                      bus info: scsi@7:0.0.2
                      logical name: /dev/sdf
                      version: 1.02
                      capabilities: removable
                      configuration: logicalsectorsize=512 sectorsize=512
                    *-medium
                         physical id: 0
                         logical name: /dev/sdf
                 *-disk:3
                      description: SCSI Disk
                      product: MS/MS-Pro
                      vendor: Generic-
                      physical id: 0.0.3
                      bus info: scsi@7:0.0.3
                      logical name: /dev/sdg
                      version: 1.03
                      serial: 3
                      capabilities: removable
                      configuration: logicalsectorsize=512 sectorsize=512
                    *-medium
                         physical id: 0
                         logical name: /dev/sdg
        *-serial
             description: SMBus
             product: SBx00 SMBus Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 14
             bus info: pci@0000:00:14.0
             version: 3c
             width: 32 bits
             clock: 66MHz
             capabilities: ht cap_list
             configuration: driver=piix4_smbus latency=0
             resources: irq:0
        *-multimedia
             description: Audio device
             product: SBx00 Azalia (Intel HDA)
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 14.2
             bus info: pci@0000:00:14.2
             logical name: card0
             logical name: /dev/snd/controlC0
             logical name: /dev/snd/hwC0D0
             logical name: /dev/snd/pcmC0D0c
             logical name: /dev/snd/pcmC0D0p
             logical name: /dev/snd/pcmC0D1p
             logical name: /dev/snd/pcmC0D2c
             version: 00
             width: 64 bits
             clock: 33MHz
             capabilities: pm bus_master cap_list
             configuration: driver=snd_hda_intel latency=64
             resources: irq:16 memory:fddf0000-fddf3fff
           *-input:0
                product: HDA ATI SB Front Mic
                physical id: 0
                logical name: input10
                logical name: /dev/input/event7
           *-input:1
                product: HDA ATI SB Rear Mic
                physical id: 1
                logical name: input11
                logical name: /dev/input/event8
           *-input:2
                product: HDA ATI SB Line
                physical id: 2
                logical name: input12
                logical name: /dev/input/event9
           *-input:3
                product: HDA ATI SB Line Out Front
                physical id: 3
                logical name: input13
                logical name: /dev/input/event10
           *-input:4
                product: HDA ATI SB Line Out Surround
                physical id: 4
                logical name: input14
                logical name: /dev/input/event11
           *-input:5
                product: HDA ATI SB Line Out CLFE
                physical id: 5
                logical name: input15
                logical name: /dev/input/event12
           *-input:6
                product: HDA ATI SB Line Out Side
                physical id: 6
                logical name: input16
                logical name: /dev/input/event13
           *-input:7
                product: HDA ATI SB Front Headphone
                physical id: 7
                logical name: input17
                logical name: /dev/input/event14
        *-isa
             description: ISA bridge
             product: SB7x0/SB8x0/SB9x0 LPC host controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 14.3
             bus info: pci@0000:00:14.3
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: isa bus_master
             configuration: latency=0
           *-pnp00:00
                product: PnP device PNP0c02
                physical id: 0
                capabilities: pnp
                configuration: driver=system
           *-pnp00:01
                product: PnP device PNP0b00
                physical id: 1
                capabilities: pnp
                configuration: driver=rtc_cmos
           *-pnp00:02
                product: PnP device PNP0c02
                physical id: 2
                capabilities: pnp
                configuration: driver=system
           *-pnp00:03
                product: PnP device PNP0c02
                physical id: 3
                capabilities: pnp
                configuration: driver=system
           *-pnp00:04
                product: PnP device PNP0c02
                physical id: 4
                capabilities: pnp
                configuration: driver=system
           *-pnp00:05
                product: PnP device PNP0c02
                physical id: 5
                capabilities: pnp
                configuration: driver=system
           *-pnp00:06
                product: PnP device PNP0c01
                physical id: 6
                capabilities: pnp
                configuration: driver=system
        *-pci:4
             description: PCI bridge
             product: SBx00 PCI to PCI Bridge
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 14.4
             bus info: pci@0000:00:14.4
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: pci subtractive_decode bus_master
             resources: ioport:e000(size=4096) memory:feb00000-febfffff
           *-firewire
                description: FireWire (IEEE 1394)
                product: VT6306/7/8 [Fire II(M)] IEEE 1394 OHCI Controller
                vendor: VIA Technologies, Inc.
                physical id: 6
                bus info: pci@0000:05:06.0
                version: c0
                width: 32 bits
                clock: 33MHz
                capabilities: pm ohci bus_master cap_list
                configuration: driver=firewire_ohci latency=64 maxlatency=32
                resources: irq:20 memory:febff800-febfffff ioport:e800(size=128)
        *-usb:6
             description: USB controller
             product: SB7x0/SB8x0/SB9x0 USB OHCI2 Controller
             vendor: Advanced Micro Devices, Inc. [AMD/ATI]
             physical id: 14.5
             bus info: pci@0000:00:14.5
             version: 00
             width: 32 bits
             clock: 66MHz
             capabilities: ohci bus_master
             configuration: driver=ohci-pci latency=64
             resources: irq:18 memory:fddf6000-fddf6fff
           *-usbhost
                product: OHCI PCI host controller
                vendor: Linux 6.8.0-51-generic ohci_hcd
                physical id: 1
                bus info: usb@7
                logical name: usb7
                version: 6.08
                capabilities: usb-1.10
                configuration: driver=hub slots=2 speed=12Mbit/s
     *-pci:1
          description: Host bridge
          product: Family 10h Processor HyperTransport Configuration
          vendor: Advanced Micro Devices, Inc. [AMD]
          physical id: 101
          bus info: pci@0000:00:18.0
          version: 00
          width: 32 bits
          clock: 33MHz
     *-pci:2
          description: Host bridge
          product: Family 10h Processor Address Map
          vendor: Advanced Micro Devices, Inc. [AMD]
          physical id: 102
          bus info: pci@0000:00:18.1
          version: 00
          width: 32 bits
          clock: 33MHz
     *-pci:3
          description: Host bridge
          product: Family 10h Processor DRAM Controller
          vendor: Advanced Micro Devices, Inc. [AMD]
          physical id: 103
          bus info: pci@0000:00:18.2
          version: 00
          width: 32 bits
          clock: 33MHz
     *-pci:4
          description: Host bridge
          product: Family 10h Processor Miscellaneous Control
          vendor: Advanced Micro Devices, Inc. [AMD]
          physical id: 104
          bus info: pci@0000:00:18.3
          version: 00
          width: 32 bits
          clock: 33MHz
          configuration: driver=k10temp
          resources: irq:0
     *-pci:5
          description: Host bridge
          product: Family 10h Processor Link Control
          vendor: Advanced Micro Devices, Inc. [AMD]
          physical id: 105
          bus info: pci@0000:00:18.4
          version: 00
          width: 32 bits
          clock: 33MHz
  *-power UNCLAIMED
       product: Standard Efficiency
       physical id: 1
       capacity: 32768mWh
  *-input:0
       product: Power Button
       physical id: 2
       logical name: input0
       logical name: /dev/input/event0
       capabilities: platform
  *-input:1
       product: Power Button
       physical id: 3
       logical name: input1
       logical name: /dev/input/event1
       capabilities: platform
```
